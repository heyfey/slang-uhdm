module top(input logic [3:0] a, output logic [3:0] o);
  always_comb begin
    o = 4'd0;
    l1: begin
      o = a;
    end : l1
    begin : l2
      l3: o = o + 4'd1;
    end : l2
  end
endmodule
