typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module dut(output logic [7:0] y);
  function automatic s_t f(input int x);
    f.a = x;
    f.b = 1;
  endfunction
  localparam P = f(3);
  if (P != 0) begin : g_y
    assign y = 1;
  end
endmodule
