package gym.com;

public class User {
    private String name;
    private String email;
    private String password;
    private String role;
    private String plan;
    private String expiry; // stored as String for display

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }

    public String getPlan() { return plan; }
    public void setPlan(String plan) { this.plan = plan; }

    public String getExpiry() { return expiry; }
    public void setExpiry(String expiry) { this.expiry = expiry; }
	public void setId(int int1) {
		// TODO Auto-generated method stub
		
	}
}
