typedef logic [3:0] nib_t;
interface n_if;
  nib_t [1:0] x;
endinterface
module top(input logic [3:0] d, output logic [7:0] o);
  n_if f();
  assign f.x = {d, ~d};
  assign o = f.x;
endmodule
