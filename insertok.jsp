<%@ page language="java" contentType="text/html; charset=EUC-KR"
    pageEncoding="EUC-KR"%>
<%@ page import="ezen.vo.*" %>    
<%@ page import="ezen.dao.*" %>  
<%
request.setCharacterEncoding("euc-kr");

MemoVO vo = new MemoVO();
vo.setTitle(request.getParameter("title"));
vo.setNote(request.getParameter("note"));
if( vo.getTitle() == null || vo.getNote() == null )
{
	response.sendRedirect("insert.jsp");
	return;
}

MemoDAO dao = new MemoDAO();
dao.Insert(vo);

//보기(view.jsp)로 이동시킨다.
response.sendRedirect("view.jsp?no=" + vo.getNo());
%>