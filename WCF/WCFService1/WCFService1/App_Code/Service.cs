using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Serialization;
using System.ServiceModel;
using System.ServiceModel.Web;
using System.Text;
using System.Data;
using System.Data.SqlClient;

// NOTE: You can use the "Rename" command on the "Refactor" menu to change the class name "Service" in code, svc and config file together.
public class Service : IService
{
	SqlConnection con = new SqlConnection(@"data source=LAPTOP-93A161T4\SQLEXPRESS;initial catalog=ecommerceapp;integrated security=true");
	public int AccBalance(int AccNo)
    {
		string s = "Select Balance from account_table where Account_no=" + AccNo + "";
		SqlCommand cmd = new SqlCommand(s, con);
		con.Open();
		int bal = Convert.ToInt32(cmd.ExecuteScalar());
		con.Close();
		return bal;
    }

	public int BalanceUpdate(int BalAmunt, int AccNo, int uid)
    {
		string s = "update account_table set Balance=" + BalAmunt + "where Account_no=" + AccNo + " and User_id=" + uid + "";
		SqlCommand cmd = new SqlCommand(s, con);
		con.Open();
		int a = cmd.ExecuteNonQuery();
		con.Close();
		return a;
    }
	public string GetData(int value)
	{
		return string.Format("You entered: {0}", value);
	}

	public CompositeType GetDataUsingDataContract(CompositeType composite)
	{
		if (composite == null)
		{
			throw new ArgumentNullException("composite");
		}
		if (composite.BoolValue)
		{
			composite.StringValue += "Suffix";
		}
		return composite;
	}
}
