CREATE DATABASE StudentDB;

USE StudentDB;

CREATE TABLE Students
(
    Id INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    City VARCHAR(50)
);

using System;
using System.Data;
using Microsoft.Data.SqlClient;

class Program
{
    // Database connection string
    static string connectionString =
        @"Server=localhost;Database=StudentDB;Trusted_Connection=True;TrustServerCertificate=True;";

    static void Main()
    {
        while (true)
        {
            Console.WriteLine("\n===== ADO.NET DATABASE OPERATIONS =====");
            Console.WriteLine("1. Insert Student");
            Console.WriteLine("2. Update Student");
            Console.WriteLine("3. Delete Student");
            Console.WriteLine("4. Display Students");
            Console.WriteLine("5. Exit");

            Console.Write("Enter your choice: ");
            int choice = Convert.ToInt32(Console.ReadLine());

            switch (choice)
            {
                case 1:
                    InsertStudent();
                    break;

                case 2:
                    UpdateStudent();
                    break;

                case 3:
                    DeleteStudent();
                    break;

                case 4:
                    DisplayStudents();
                    break;

                case 5:
                    return;

                default:
                    Console.WriteLine("Invalid Choice!");
                    break;
            }
        }
    }

    // INSERT Operation
    static void InsertStudent()
    {
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            con.Open();

            Console.Write("Enter ID: ");
            int id = Convert.ToInt32(Console.ReadLine());

            Console.Write("Enter Name: ");
            string name = Console.ReadLine();

            Console.Write("Enter Age: ");
            int age = Convert.ToInt32(Console.ReadLine());

            Console.Write("Enter City: ");
            string city = Console.ReadLine();

            string query = "INSERT INTO Students VALUES (@Id, @Name, @Age, @City)";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                cmd.Parameters.Add("@Name", SqlDbType.VarChar, 50).Value = name;
                cmd.Parameters.Add("@Age", SqlDbType.Int).Value = age;
                cmd.Parameters.Add("@City", SqlDbType.VarChar, 50).Value = city;

                cmd.ExecuteNonQuery();
                Console.WriteLine("Student Inserted Successfully!");
            }
        }
    }

    // UPDATE Operation
    static void UpdateStudent()
    {
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            con.Open();

            Console.Write("Enter Student ID to Update: ");
            int id = Convert.ToInt32(Console.ReadLine());

            Console.Write("Enter New Name: ");
            string name = Console.ReadLine();

            Console.Write("Enter New Age: ");
            int age = Convert.ToInt32(Console.ReadLine());

            Console.Write("Enter New City: ");
            string city = Console.ReadLine();

            string query = "UPDATE Students SET Name=@Name, Age=@Age, City=@City WHERE Id=@Id";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                cmd.Parameters.Add("@Name", SqlDbType.VarChar, 50).Value = name;
                cmd.Parameters.Add("@Age", SqlDbType.Int).Value = age;
                cmd.Parameters.Add("@City", SqlDbType.VarChar, 50).Value = city;

                int rows = cmd.ExecuteNonQuery();

                Console.WriteLine(rows > 0 ?
                    "Student Updated Successfully!" :
                    "Student ID Not Found!");
            }
        }
    }

    // DELETE Operation
    static void DeleteStudent()
    {
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            con.Open();

            Console.Write("Enter Student ID to Delete: ");
            int id = Convert.ToInt32(Console.ReadLine());

            string query = "DELETE FROM Students WHERE Id=@Id";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.Add("@Id", SqlDbType.Int).Value = id;

                int rows = cmd.ExecuteNonQuery();

                Console.WriteLine(rows > 0 ?
                    "Student Deleted Successfully!" :
                    "Student ID Not Found!");
            }
        }
    }

    // SELECT Operation
    static void DisplayStudents()
    {
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            con.Open();

            string query = "SELECT * FROM Students";

            using (SqlCommand cmd = new SqlCommand(query, con))
            using (SqlDataReader reader = cmd.ExecuteReader())
            {
                Console.WriteLine("\nID\tName\tAge\tCity");
                Console.WriteLine("--------------------------------");

                while (reader.Read())
                {
                    Console.WriteLine(
                        reader["Id"] + "\t" +
                        reader["Name"] + "\t" +
                        reader["Age"] + "\t" +
                        reader["City"]);
                }
            }
        }
    }
}
