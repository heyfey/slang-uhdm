module top (output logic [3:0] o);
  typedef struct packed { logic [1:0] a; logic [1:0] b; logic [1:0] c; } e_t;
  localparam e_t EA = '{2'b01, 2'b00, 2'b11};
  if (1) begin : g
    assign o = EA[3:0];
  end
endmodule
