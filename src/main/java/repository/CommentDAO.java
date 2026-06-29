package repository;
//CommentDAO.java
import domain.Comment;
import java.util.List;

public interface CommentDAO {

	int insert(Comment comment);

	List<Comment> getList(int bno);
	
	int update(Comment comment);

	int delete(int cno);

	
}