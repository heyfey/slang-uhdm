package pk; typedef struct packed signed { logic [1:0] a; logic b; } t_s; endpackage
module top; pk::t_s x; endmodule
