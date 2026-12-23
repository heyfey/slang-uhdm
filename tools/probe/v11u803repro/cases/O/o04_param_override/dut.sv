`define TG(Q) Q``.value
module sub #(parameter logic [3:0] P = 0)(output logic [3:0] o); assign o = P; endmodule
module top(output logic [3:0] y);
  typedef struct packed { logic [3:0] value; } s_t;
  localparam s_t rq = '{value: 4'h5};
  sub #(.P(`TG(rq))) u(.o(y));
endmodule
