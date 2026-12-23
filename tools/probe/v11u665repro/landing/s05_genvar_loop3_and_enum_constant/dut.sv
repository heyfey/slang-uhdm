module top(input logic [31:0] a, output logic [31:0] o [1:3], output logic [31:0] p);
  typedef enum {E4 = 4, E8 = 8} e_t;
  for (genvar i = 1; i < 4; i++) begin : g
    assign o[i] = {<<i{a}};
  end
  assign p = {<<E8{a}};
endmodule
