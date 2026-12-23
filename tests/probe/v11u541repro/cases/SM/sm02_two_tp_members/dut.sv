module dut #(
    parameter type a_t = logic [1:0],
    parameter type b_t = logic [2:0],
    parameter type T = struct packed { a_t x; b_t y; }
) (input T i, output b_t o);
  assign o = i.y;
endmodule
