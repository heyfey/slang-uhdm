module top(input logic [3:0] a, output logic [3:0] o);
  always_comb begin
    o = 4'd0;
    l1: begin
      o = a;
    end
    begin : l2
      o = o + 4'd1;
    end
    l3: if (a[0]) begin
      l4: if (a[1]) o = 4'd7;
    end
  end
endmodule
