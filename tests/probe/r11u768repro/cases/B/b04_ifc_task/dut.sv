package p;
  typedef enum bit [1:0] {SEV_INFO, SEV_WARN, SEV_ERR} sev_t;
endpackage
interface ifc;
  task t();
    p::sev_t s;
    s = p::SEV_WARN;
  endtask
endinterface
module top;
  ifc i();
endmodule
