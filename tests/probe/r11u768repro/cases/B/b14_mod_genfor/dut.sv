package p;
  typedef enum bit [1:0] {SEV_INFO, SEV_WARN, SEV_ERR} sev_t;
endpackage
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    initial begin
      p::sev_t s;
      s = p::SEV_WARN;
    end
  end
endmodule
