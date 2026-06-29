package controller;
//boardcontroller.java
import java.io.File;
import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import domain.Board;
import domain.PagingVO;
import handler.FileRemoveHandler;
import handler.PagingHandler;
import net.coobird.thumbnailator.Thumbnails;
import service.BoardService;
import service.BoardServiceImpl;

@WebServlet("/brd/*")
public class BoardController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final Logger log = LoggerFactory.getLogger(BoardController.class);
	private RequestDispatcher rdp;

	private String destPage;

	private BoardService bsv; 

    public BoardController() {
    	bsv = new BoardServiceImpl();
    }


	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// get, post 둘다 여기서 처리
		log.info(">>> BoardController service method in Test");

		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");

		response.setContentType("text/html; charset=UTF-8");

		String uri = request.getRequestURI();
		log.info(">>> uri >> {}", uri); 
		String path = uri.substring(uri.lastIndexOf("/")+1);
		log.info(">>> path >> {}", path);

		switch(path) {
		case "register": 
			destPage = "/board/register.jsp";
			rdpForward(request, response);
			break;

		case "insert":
			try {
				String savePath = getServletContext().getRealPath("/_fileUpload");

				File fileDir = new File(savePath);
				log.info(">> fileDir >> {}", fileDir.toString());

				DiskFileItemFactory fileItemFactory = new DiskFileItemFactory();
				fileItemFactory.setRepository(fileDir);
				fileItemFactory.setSizeThreshold(1024*1024*3);

				Board board = new Board();

				ServletFileUpload fileupload = new ServletFileUpload(fileItemFactory);

				List<FileItem> fileItem = fileupload.parseRequest(request);

				log.info(">> list file item >> {}", fileItem);

				for(FileItem item : fileItem) {
					log.info(">> item >> {}", item);
					switch(item.getFieldName()) {
					case "title": 
						String title = item.getString("utf-8");
						board.setTitle(title);
						break;
					case "writer": 
						board.setWriter(item.getString("utf-8"));
						break;
					case "contents": 
						board.setContents(item.getString("utf-8"));
						break;
					case "imagefile": 
						if(item.getSize() > 0) {
							String fileName = item.getName();
							fileName = System.currentTimeMillis()+"_"+fileName;

							log.info(">> fileName >>{}", fileName);
							File uploadFile = new File(fileDir+File.separator+fileName);
							log.info(">> uploadFile >>{}", uploadFile.toString());

							try {
								item.write(uploadFile);
								board.setImagefile(fileName);

								Thumbnails.of(uploadFile)
									.size(75, 75)
									.toFile(new File(fileDir+File.separator+"th_"+fileName));

							} catch (Exception e) {
								log.info(">> file upload on disk error");
								e.printStackTrace();
							}

						}  // if end
						break;
					} 
				}
				int isOk = bsv.insert(board);

				log.info(">>> insert {}", (isOk > 0) ? "성공" : "실패");

				destPage="list";
				response.sendRedirect(destPage);

			} catch (Exception e) {
				e.printStackTrace();
			}

			break;

		case "list" :
			try {
				PagingVO pagingVO = new PagingVO(); // pageNo = 1 / qty = 10

				if(request.getParameter("pageNo") != null) {
					int pageNo = Integer.parseInt(request.getParameter("pageNo"));
					int qty = Integer.parseInt(request.getParameter("qty"));
					String type = request.getParameter("type");
					String keyword = request.getParameter("keyword");

					pagingVO = new PagingVO(pageNo, qty, type, keyword);
				}


				List<Board> list = bsv.getList(pagingVO);	
				int totalCount = bsv.getTotal(pagingVO);


				PagingHandler ph = new PagingHandler(pagingVO, totalCount);
				log.info(">>> ph >>{}", ph);

				request.setAttribute("list", list);
				request.setAttribute("ph", ph);
				destPage="/board/list.jsp";
				rdpForward(request, response);

			} catch (Exception e) {
				// TODO: handle exception
				e.printStackTrace();
			}
			break;

		case "detail": case "modify":
			try {
				int bno = Integer.parseInt(request.getParameter("bno"));

				Board board = bsv.getDetail(bno);
				request.setAttribute("board", board);
				destPage="/board/"+path+".jsp";
				rdpForward(request, response);

			} catch (Exception e) {
				// TODO: handle exception
				e.printStackTrace();
			}
			break;

		case "update":
			try {
				// file 있는 경우
				String savePath = getServletContext().getRealPath("/_fileUpload");
				File fileDir = new File(savePath);
				int size = 1024*1024*3;

				DiskFileItemFactory fileItemFactory = new DiskFileItemFactory(size, fileDir);

				Board board = new Board();

				ServletFileUpload fileUpload = new ServletFileUpload(fileItemFactory);

				List<FileItem> itemList = fileUpload.parseRequest(request);

				String old_file = null; // 기존 이미지 파일이 있다면 여기다 저장

				for(FileItem item : itemList) {
					// item fieldName => input name = ""
					switch(item.getFieldName()) {
					case "bno": 
						board.setBno(Integer.parseInt(item.getString("utf-8")));
						break;
					case "title": 
						board.setTitle(item.getString("utf-8"));
						break;
					case "contents":
						board.setContents(item.getString("utf-8"));
						break;
					case "imagefile": 
						old_file = item.getString("utf-8");
						break;
					case "newfile": 
						if(item.getSize() > 0) {
							if(old_file != null) {
								FileRemoveHandler fh = new FileRemoveHandler();
								boolean isDel = fh.deleteFile(savePath, old_file);								
							}
							String fileName = System.currentTimeMillis()+"_"+item.getName();
							File uploadFile = new File(fileDir+File.separator+fileName);
							try {

								item.write(uploadFile);
								board.setImagefile(fileName);

								Thumbnails.of(uploadFile)
									.size(75, 75)
									.toFile(new File(fileDir+File.separator+"th_"+fileName));

							} catch (Exception e) {
								log.info("file upload update error");
								e.printStackTrace();
							}

						}else {
							board.setImagefile(old_file);
						}

						break;
					}
				}

				// file 없는 경우
//				int bno = Integer.parseInt(request.getParameter("bno"));
//				String title = request.getParameter("title");
//				String contents = request.getParameter("contents");
//				
//				Board board = new Board();
//				board.setBno(bno);
//				board.setTitle(title);
//				board.setContents(contents);

				log.info(">>> update board {}", board);

				int isOk = bsv.update(board);
				log.info(">>> update {}", (isOk > 0) ? "성공" : "실패");

				// 보낼 페이지 주소 => detail case로 보내고 싶음.
				destPage = "detail?bno="+board.getBno();
				response.sendRedirect(destPage);
				


			} catch (Exception e) {
				// TODO: handle exception
				e.printStackTrace();
			}
			break;


			
		case "delete":
			try {
				int bno = Integer.parseInt(request.getParameter("bno"));

				// db 에 삭제 요청
				bsv.delete(bno);

				destPage = "list"; // 내부 케이스를 돌아야 함.
				response.sendRedirect(destPage);


			} catch (Exception e) {
				// TODO: handle exception
				e.printStackTrace();
			}
			break;


		}
		
	}
	
	private void rdpForward(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// 처리가 완료된 응답객체를 보내기
		// RequestDispatcher  응답객체를 전달하는 역할  /  destPage값을 전달
		rdp = request.getRequestDispatcher(destPage);
		// 전송
		rdp.forward(request, response);
		
		
	}


	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// jsp에서 method="get"인 처리를 하는 영역
		service(request, response);
	}


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// jsp에서 method="post"인 처리를 하는 영역
		service(request, response);
	}

}