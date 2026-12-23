package p;
  typedef enum bit [1:0] {SEV_INFO, SEV_WARN, SEV_ERR} sev_t;
endpackage
program prg;
  initial begin
    p::sev_t s;
    s = p::SEV_WARN;
  end
endprogram
module top;
  prg u();
endmodule
