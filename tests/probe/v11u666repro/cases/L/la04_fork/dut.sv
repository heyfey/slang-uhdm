module top(input logic [3:0] a, output logic [3:0] o);
  initial begin
    j1: fork
      o = a;
    join
  end
endmodule
