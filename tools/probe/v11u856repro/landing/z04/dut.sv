interface ifc;
  logic [3:0] d;
  task put(input logic [3:0] v);
    d = v;
  endtask
  function logic [3:0] get();
    return d;
  endfunction
endinterface
module top(input logic clk, input logic [3:0] a, output logic [3:0] y);
  ifc i0();
  always @(posedge clk) begin
    i0.put(a);
    i0. put (a + 1);
  end
  assign y = i0.get();
  for (genvar g = 0; g < 2; g++) begin : gb
    ifc ii();
    initial ii.put(4'd1);
  end
  initial begin
    gb[0].ii.put(4'd2);
    top.i0.put(4'd3);
  end
endmodule
