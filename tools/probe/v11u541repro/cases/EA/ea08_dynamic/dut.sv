module dut (input logic [3:0] x, output logic [3:0] o);
  typedef enum logic [1:0] { A, B, C } e_t;
  e_t [1:0] q [$];
  initial q.push_back(x);
  assign o = x;
endmodule
