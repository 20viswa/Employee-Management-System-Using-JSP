package com.employee.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.employee.model.Employee;

public class EmployeeDao {
	Connection con=null;
	
	public boolean saveEmployee(Employee employee) throws ClassNotFoundException, SQLException {
		con=ConnectionManagement.getConnection();
		PreparedStatement ps=con.prepareStatement("insert into employee (name,age,email,password,gender,mobile,department,address) values (?,?,?,?,?,?,?,?)");
		ps.setString(1, employee.getName());
		ps.setInt(2, employee.getAge());
		ps.setString(3, employee.getEmail());
		ps.setString(4, employee.getPassword());
		ps.setString(5, employee.getGender());
		ps.setString(6, employee.getMobile());
		ps.setString(7, employee.getDepartment());
		ps.setString(8, employee.getAddress());
		
		int status=ps.executeUpdate();
		if(status != -1) {
			return true;
		}
		return false;
	}
	
	public void commit() {
		try {
			con.commit();
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
	
	public void rollback() {
		try {
			con.rollback();
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	public Employee login(String email, String password) throws ClassNotFoundException, SQLException {
		Connection con=ConnectionManagement.getConnection();
		PreparedStatement ps=con.prepareStatement("select * from employee where email = ? and password = ?");
		ps.setString(1, email);
		ps.setString(2, password);
		ResultSet set=ps.executeQuery();
		Employee employee=new Employee();
		while(set.next()) {
			employee.setId(set.getInt(1));
			employee.setName(set.getString(2));
			employee.setAge(set.getInt(3));
			employee.setEmail(set.getString(4));
			employee.setPassword(set.getString(5));
			employee.setMobile(set.getString(6));
			employee.setGender(set.getString(7));
			employee.setDepartment(set.getString(8));
			employee.setAddress(set.getString(9));
			return employee;
		}
		return null;
	}

	public List<Employee> findAll() throws ClassNotFoundException, SQLException {
		con=ConnectionManagement.getConnection();
		PreparedStatement ps=con.prepareStatement("select * from employee");
		ResultSet set=ps.executeQuery();
		
		List<Employee> list=new ArrayList<Employee>();
		while(set.next()) {
			Employee employee=new Employee();
			employee.setId(set.getInt(1));
			employee.setName(set.getString(2));
			employee.setAge(set.getInt(3));
			employee.setEmail(set.getString(4));
			employee.setPassword(set.getString(5));
			employee.setMobile(set.getString(6));
			employee.setGender(set.getString(7));
			employee.setDepartment(set.getString(8));
			employee.setAddress(set.getString(9));
			list.add(employee);
		}
		return list;
	}

	public void deleteById(int id) throws ClassNotFoundException, SQLException {
		con=ConnectionManagement.getConnection();
		PreparedStatement ps=con.prepareStatement("delete from employee where id=?");
		ps.setInt(1, id);
		ps.executeUpdate();
	}

	public void updateEmployee(Employee employee) throws SQLException, ClassNotFoundException {
		con=ConnectionManagement.getConnection();
		PreparedStatement ps=con.prepareStatement("update employee set name=?,age=?,email=?,password=?,gender=?,mobile=?,department=?,address=? where id=?");
		ps.setString(1, employee.getName());
		ps.setInt(2, employee.getAge());
		ps.setString(3, employee.getEmail());
		ps.setString(4, employee.getPassword());
		ps.setString(5, employee.getGender());
		ps.setString(6, employee.getMobile());
		ps.setString(7, employee.getDepartment());
		ps.setString(8, employee.getAddress());
		ps.setInt(9, employee.getId());
		
		ps.executeUpdate();
				
	}

	public Employee findById(int id) throws ClassNotFoundException, SQLException {
		con = ConnectionManagement.getConnection();
		PreparedStatement ps=con.prepareStatement("select * from employee where id=?");
		ps.setInt(1, id);
		ResultSet set=ps.executeQuery();
		Employee employee=new Employee();
		if(set.next()) {
			employee.setId(set.getInt(1));
			employee.setName(set.getString(2));
			employee.setAge(set.getInt(3));
			employee.setEmail(set.getString(4));
			employee.setPassword(set.getString(5));
			employee.setMobile(set.getString(6));
			employee.setGender(set.getString(7));
			employee.setDepartment(set.getString(8));
			employee.setAddress(set.getString(9));
			return employee;
		}
		return null;
	}
}
