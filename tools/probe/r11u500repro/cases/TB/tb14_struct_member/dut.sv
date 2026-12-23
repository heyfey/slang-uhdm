// r11u500 TB: `$bits` of a module typedef struct whose member is a type parameter (c9e457ab0c).
module child #(parameter type tag_t = logic) (output logic o);
  typedef struct packed { tag_t tag; logic v; } entry_t;
  localparam int unsigned BITS = $bits(entry_t);
  assign o = '0;
endmodule
module dut(output logic o1, o2);
  child #(.tag_t(logic [4:0])) u1 (.o(o1));
  child u2 (.o(o2));
endmodule
