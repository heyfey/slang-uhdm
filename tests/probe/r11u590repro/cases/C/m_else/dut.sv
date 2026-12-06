module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed {logic [3:0] a;} T;
  if (!P) begin : f
    assign o = 0;
  end else begin : g
    T w;
    assign o = i;
  end
endmodule
