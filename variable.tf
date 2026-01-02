variable "Network_app" {
  description = "creating Network setup for app"
  type = object({
    vpcname = string
    vpccidr = string
    pr_sub_info = object({
      prsubnetname = string
      prsubnetaz   = string
      prsubnetcidr  = string
      })
    pub_sub_info = object({
      pubsubname = string
      pubsubaz = string
      pubsubcidr = string
    })
    sg_info = object({
      sgname = string
      sgdescription = string
    })
    
  })
default = {
 vpcname = "myvpcnw"
 vpccidr = "10.0.0.0/16"
 pr_sub_info = { 
  prsubnetname = "dbsub"
  prsubnetaz = "ap-south-1a"
  prsubnetcidr = "10.0.3.0/24"
 }
pub_sub_info = {
  pubsubname = "appsub"
  pubsubaz = "ap-south-1b"
  pubsubcidr = "10.0.2.0/24"
}
sg_info = {
  sgname = "myfirstsg"
  sgdescription = "myfirstsg"
}
}
}