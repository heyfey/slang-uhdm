module top(input a, output [3:0] z);
  reg [3:0] r;
  task t;
    logic [3:0] q;
    begin q = {4{a}}; r = q; end
  endtask
  always @* t;
  assign z = r;
endmodule
