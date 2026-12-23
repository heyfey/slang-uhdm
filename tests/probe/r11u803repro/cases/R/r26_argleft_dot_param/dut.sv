// § pasteRunRunningLayout803
`define TG(Q) Q``.value
module top(output logic [3:0] y);
  typedef struct packed { logic [3:0] value; } s_t;
  localparam s_t rq = '{value: 4'h5};
  localparam logic [3:0] V = `TG(rq) & 4'h3;
  assign y = V;
endmodule
