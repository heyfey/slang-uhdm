module child #(parameter int A = 1) (output logic [1:0] o);
  localparam bit W = A != 0;
  localparam bit U = W && (A != 1);
  if (U) begin : g
    assign o = 2'b01;
  end else begin : g
    assign o = 2'b10;
  end
endmodule
module top (output logic [1:0] o);
  child u_c (.o(o));
endmodule
