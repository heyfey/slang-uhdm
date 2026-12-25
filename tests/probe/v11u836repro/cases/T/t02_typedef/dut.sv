module top(output logic [3:0] y);
  (* k = "v" *) typedef logic [3:0] n_t;
  n_t v;
  assign y = v;
endmodule
