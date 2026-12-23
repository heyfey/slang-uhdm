package pq;
  typedef struct packed { logic [7:0] u; logic [7:0] v; } q_t;
endpackage
module leaf #(parameter pq::q_t CF = '{u: 8'h05, v: 8'd9}) (output logic [7:0] o);
  if (1) begin : blk
    assign o = (CF.v == 8'd9) ? 8'd1 : 8'd2;
  end
endmodule
module top(output logic [7:0] o1, output logic [7:0] o2);
  leaf l1(.o(o1));
  leaf #(.CF('{u: 8'h06, v: 8'd7})) l2(.o(o2));
endmodule
