module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  if (P) begin : g
    typedef struct packed { logic [1:0][7:0] ew8; logic [15:0] ew16; } S;
    typedef struct packed { S [2:0] ops; } T;
    T w;
    always_comb begin w = '0; w.ops[1].ew16 = {i, i, i, i}; end
    assign o = w.ops[1].ew16[3:0];
  end
endmodule
