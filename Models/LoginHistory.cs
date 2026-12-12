using System;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace Sheremetov_Authorization.Models
{
    [Table("LoginHistory")]
    public class LoginHistory
    {
        [Key]
        public int Id { get; set; }

        [Column("UserLogin")]
        public string UserLogin { get; set; }

        [Column("AttemptTime")]
        public DateTime AttemptTime { get; set; }

        [Column("IsSuccess")]
        public bool IsSuccess { get; set; }

        [Column("FailReason")]
        public string FailReason { get; set; }
    }
}
