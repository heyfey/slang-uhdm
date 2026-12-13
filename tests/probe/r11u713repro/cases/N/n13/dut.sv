typedef logic [7:0] ele_t;
typedef ele_t [3:0] sh_t;
module top(input logic [31:0] r, output logic [31:0] o);
  sh_t a [2];
  always_comb begin
    a[0] = r;
    a[1] = a[0];
  end
  assign o = a[1];
endmodule
