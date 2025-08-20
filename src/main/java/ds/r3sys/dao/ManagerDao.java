package ds.r3sys.dao;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import ds.r3sys.model.Manager;

@Component
public class ManagerDao 
{
	@Autowired
	private HibernateTemplate hibernateTemplate;

	public ManagerDao() {
		super();
		// TODO Auto-generated constructor stub
	}

	public ManagerDao(HibernateTemplate hibernateTemplate) {
		super();
		this.hibernateTemplate = hibernateTemplate;
	}

	@Override
	public String toString() {
		return "ManagerDao [hibernateTemplate=" + hibernateTemplate + "]";
	}

	public HibernateTemplate getHibernateTemplate() {
		return hibernateTemplate;
	}

	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}
	
	public Manager getInfo(String email)
	{
		Manager manager= hibernateTemplate.get(Manager.class,email);
		return manager;
	}
    
	@Transactional
	public void setPassword(Manager manager)
	{
		hibernateTemplate.update(manager);
		
	}

}
