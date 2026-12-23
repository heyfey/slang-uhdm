module ip #(parameter logic [7:0] A = 8'h11) (output logic [15:0] o);
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  if (1) begin : g
    localparam s_t S = '{a: A, b: 8'h5};
    assign o = S;
  end
endmodule
module top (output logic [15:0] o);
  ip #(.A(8'h81)) u (.o);
endmodule
