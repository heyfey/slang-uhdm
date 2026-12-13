typedef logic [3:0] nib_t;
typedef nib_t [1:0] sh_t;
module top (input logic [7:0] r, output logic [7:0] o);
  sh_t lone [2];
  always_comb begin
    lone[0] = r;
    lone[1] = ~r;
  end
  assign o = lone[0] ^ lone[1];
endmodule
