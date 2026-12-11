module ch #(parameter S = 2)(output logic [31:0] q);
  typedef enum {A, B = S, C} e_t;
  e_t e;
  assign q = e;
endmodule
module top(output logic [31:0] o [4]);
  for (genvar i = 0; i < 3; i++) begin : l
    ch #(.S(i + 4)) c (.q(o[i]));
  end
  if (1) begin : g
    ch c (.q(o[3]));
  end
endmodule
