// pass 797: a module-local struct typedef chosen by a parameter, two instances whose member `y` is another declaration
module child #(parameter bit SEL = 0) (output logic [7:0] b_o);
  typedef struct packed { logic [7:0] x; logic [7:0] y; } a_t;
  typedef struct packed { logic [3:0] w; logic [7:0] y; } b_t;
  if (SEL == 0) begin : g
    localparam a_t I = '{x: 8'd1, y: 8'd2};
    assign b_o = I.y;
  end else begin : g
    localparam b_t I = '{w: 4'd1, y: 8'd3};
    assign b_o = I.y;
  end
endmodule
module dut (output logic [7:0] a, b);
  child #(.SEL(0)) u0 (.b_o(a));
  child #(.SEL(1)) u1 (.b_o(b));
endmodule
