interface ifc;
  logic [3:0] d;
  task automatic put(input logic [3:0] x);
    localparam logic [3:0] M = 4'hA;
    d = x ^ M;
  endtask
endinterface
module top(input logic [3:0] a);
  ifc i();
  always_comb i.put(a);
endmodule
