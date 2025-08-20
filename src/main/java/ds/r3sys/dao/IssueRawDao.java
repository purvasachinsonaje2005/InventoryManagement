package ds.r3sys.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import ds.r3sys.model.IssueRaw;

@Component
public class IssueRawDao 
{
	@Autowired
	private HibernateTemplate hibernateTemplate;

	public IssueRawDao(HibernateTemplate hibernateTemplate) {
		super();
		this.hibernateTemplate = hibernateTemplate;
	}

	@Override
	public String toString() {
		return "IssueRawDao [hibernateTemplate=" + hibernateTemplate + "]";
	}

	public IssueRawDao() {
		super();
		// TODO Auto-generated constructor stub
	}

	public HibernateTemplate getHibernateTemplate() {
		return hibernateTemplate;
	}

	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}
	
	@Transactional
	public int addIssueRaw(IssueRaw issueRaw) 
	{
		int i = (Integer) hibernateTemplate.save(issueRaw);
		return i;
	}

	/*@Transactional
	public void issueRaw(int rid, float irquantity) 
	{
		IssueRaw issueRaw = hibernateTemplate.get(issueRaw.class, rid);
		if(issueRaw != null)
		{
			float rquantity=issueRaw.getRquantity();

			if(rquantity>=irquantity)
			{
				float rquantity = issueRaw.getRquantity();
				issueRaw.setRquantity(rquantity-irquantity);
				hibernateTemplate.update(issueRaw);
			}
			
		}
		else
		{
			System.err.println("Not Found");
		}
	}*/
	
	public List<IssueRaw> issueRawMaterial()
	{
		List<IssueRaw> issueMaterials =hibernateTemplate.loadAll(IssueRaw.class);
		return issueMaterials;
	}
	
	@Transactional
	public void delIssueRaw(int irid) 
	{
		IssueRaw issueRaw = hibernateTemplate.get(IssueRaw.class, irid);
	    hibernateTemplate.delete(issueRaw);
	}

}
