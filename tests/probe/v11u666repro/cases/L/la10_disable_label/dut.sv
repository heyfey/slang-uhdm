module top(input logic [3:0] a, output logic [3:0] o);
  initial begin
    o = 4'd0;
    l1: for (int i = 0; i < 4; i++) begin
      if (a[i]) disable l1;
      o = o + 4'd1;
    end
    l2: while (o < 4'd2) begin
      o = o + 4'd1;
    end
  end
endmodule
