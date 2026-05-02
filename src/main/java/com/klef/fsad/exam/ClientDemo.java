package com.klef.fsad.exam;

import org.hibernate.*;
import org.hibernate.cfg.Configuration;
import org.hibernate.query.Query;
import java.util.Date;

public class ClientDemo 
{
    public static void main(String[] args) 
    {
        Configuration cfg = new Configuration().configure();
        SessionFactory sf = cfg.buildSessionFactory();
        Session session = sf.openSession();

        // -------- INSERT --------
        Transaction tx = session.beginTransaction();
        Delivery d = new Delivery();
        d.setId(101);
        d.setName("Gayatri");
        d.setDate(new Date());
        d.setStatus("Delivered");
        d.setAddress("Hyderabad");
        session.save(d);
        tx.commit();
        System.out.println("Inserted Successfully");

        // -------- DELETE (HQL) --------
       // Transaction tx2 = session.beginTransaction();
       // String hql = "delete from Delivery where id=?1";
        //Query q = session.createQuery(hql);
        //q.setParameter(1, 101);
        //int result = q.executeUpdate();
        //tx2.commit();
        //System.out.println("Deleted Rows: " + result);

        session.close();
        sf.close();
    }
}
