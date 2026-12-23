module leaf #(parameter type tag_t = logic) (output logic [31:0] y);
  function automatic int f();
    typedef struct packed { tag_t tag; logic v; } e2_t;
    return $bits(e2_t);
  endfunction
  assign y = f();
endmodule
module dut (output logic [31:0] y);
  leaf #(.tag_t(logic [43:0])) u (.y(y));
endmodule
