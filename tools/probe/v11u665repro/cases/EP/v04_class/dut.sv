class c #(parameter S = 2);
  typedef enum logic [3:0] { C = S, D } e_t;
endclass
module dut (output logic [3:0] o);
  c#()::e_t x;
  assign o = c#()::C;
endmodule
