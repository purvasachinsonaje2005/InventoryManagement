package ds.r3sys.dao;

import java.util.List;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import ds.r3sys.model.IssueProcessed;

@Component
public class IssueProcessedDao 
{
	@Autowired
	private HibernateTemplate hibernateTemplate;

	public IssueProcessedDao() {
		super();
		// TODO Auto-generated constructor stub
	}

	public IssueProcessedDao(HibernateTemplate hibernateTemplate) {
		super();
		this.hibernateTemplate = hibernateTemplate;
	}

	@Override
	public String toString() {
		return "IssueProcessedDao [hibernateTemplate=" + hibernateTemplate + "]";
	}

	public HibernateTemplate getHibernateTemplate() {
		return hibernateTemplate;
	}

	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}
	
	@Transactional
	public int addIssueProcessed(IssueProcessed issueprocessed) 
	{
		int i=(Integer)hibernateTemplate.save(issueprocessed);
		return i;
	}
	
	@Transactional
	public List<IssueProcessed> getAllIssueProcessed() 
	{
		List<IssueProcessed> issueProcesseds=hibernateTemplate.loadAll(IssueProcessed.class);
		return issueProcesseds;
	}

	@Transactional
	public void delIssuePItem(int ipid)
	{
		IssueProcessed  issueProcessed  = hibernateTemplate.get(IssueProcessed.class, ipid) ;
		hibernateTemplate.delete(issueProcessed);
	}

}
