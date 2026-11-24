module top (input logic clk, input logic [7:0] d, output logic [7:0] o);
  typedef logic [7:0] tab_t [2];
  task automatic tk(input logic [7:0] x, output logic [7:0] y);
    tab_t t;
    t[0] = x;
    t[1] = ~x;
    y = t[1];
  endtask
  always_ff @(posedge clk) tk(d, o);
endmodule
