module top(input logic [1:0] k, output logic [1:0] z);
  if (1) begin : blk
    union packed {logic [1:0] a; bit [1:0] b;} p;
    assign p = k;
    assign z = p.a;
  end
endmodule
