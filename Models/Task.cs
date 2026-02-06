using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using System.Linq;
using System.Web;

namespace TaskManagementSystem.Models
{
    [Table("Tasks")]
    public class Task
    {
        [Key]
        public int TaskId { get; set; }

        [Required]
        [StringLength(200)]
        public string Title { get; set; }

        public string Description { get; set; }

        [Required]
        public int AssignedTo { get; set; }

        public DateTime CreatedDate { get; set; }

        public DateTime AssignedDate { get; set; }

        [StringLength(20)]
        public string Status { get; set; } // New, InProgress, Completed

        [StringLength(255)]
        public string AttachmentFileName { get; set; }

        [StringLength(500)]
        public string AttachmentFilePath { get; set; }

        [Required]
        public int CreatedBy { get; set; }

        // Navigation Properties
        [ForeignKey("AssignedTo")]
        public virtual User AssignedToUser { get; set; }

        [ForeignKey("CreatedBy")]
        public virtual User CreatedByUser { get; set; }
    }
}