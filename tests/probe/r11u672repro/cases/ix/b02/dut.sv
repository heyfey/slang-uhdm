module dut(input logic [3:0] arr [4], output logic [7:0] x);
  typedef enum {A, B} e_t;
  e_t e;
  always_comb begin
    x = e.name[0];
  end
endmodule
