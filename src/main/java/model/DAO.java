package model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class DAO {
	/** Modulo de conexão **/
	// Parametros de conxão

	private String driver = "com.mysql.cj.jdbc.Driver";
	private String url = "jdbc:mysql://127.0.0.1:3306/dbagenda?useTimeZone=true&severTimezone=UTC";
	private String user = "root";
	private String password = "sql123";

	// metodo conexão
	private Connection conectar() {
		Connection con = null;
		try {
			Class.forName(driver);
			con = DriverManager.getConnection(url, user, password);
			return con;
		} catch (Exception e) {
			System.out.println(e);
			return null;
		}
	}

	public void inseirdados(JavaBeans contato) {
		String create = "insert into contatos(nome,fone,email,senha)values(?,?,?,?)";
		try {
			Connection con = conectar();

			PreparedStatement pst = con.prepareStatement(create);

			pst.setString(1, contato.getNome());
			pst.setString(2, contato.getFone());
			pst.setString(3, contato.getEmail());
			pst.setString(4, contato.getSenha());

			pst.executeUpdate();

			con.close();
		} catch (Exception e) {
			System.out.println(e);
		}
	}

	public ArrayList<JavaBeans> listarUsuarios() {
		ArrayList<JavaBeans> contatos = new ArrayList<>();
		String read = "select *from contatos order by nome";
		try {
			Connection con = conectar();
			PreparedStatement pst = con.prepareStatement(read);
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				String idcon = rs.getString(1);
				String nome = rs.getString(2);
				String fone = rs.getString(3);
				String email = rs.getString(4);
				String senha = rs.getString(5);

				contatos.add(new JavaBeans(idcon, nome, fone, email, senha));

			}
			con.close();
			return contatos;
		} catch (Exception e) {
			System.out.println(e);
			return null;
		}

	}
	 public boolean autenticar(String email, String senha) {
	        String sql = "SELECT * FROM contatos WHERE email=? AND senha=?";
	        try {
	            Connection con = conectar();
	            PreparedStatement stmt = con.prepareStatement(sql);
	            stmt.setString(1, email);
	            stmt.setString(2, senha);

	            ResultSet rs = stmt.executeQuery();
	            return rs.next(); // true se encontrou

	        } catch (Exception e) {
	            System.out.println("Erro ao autenticar: " + e);
	            return false;
	        }
	    }

	
}
