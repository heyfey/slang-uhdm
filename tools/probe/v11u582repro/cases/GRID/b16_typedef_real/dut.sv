typedef real rt_t;
module top (output logic [31:0] q);
  localparam rt_t P = 3.0;
  assign q = P;
endmodule
