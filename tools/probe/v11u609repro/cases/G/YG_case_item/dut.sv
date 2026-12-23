module dut(input logic [7:0] d, output logic [2:0] o);
  logic [2:0] r;
  logic [2:0] q;
  typedef struct packed {logic [2:0] a; logic [2:0] b;} s_t;
  s_t sv;
  task automatic g(input logic [2:0] a);
    q = a;
  endtask
  task automatic gs(input s_t a);
    q = a.a;
  endtask
  function automatic void vf(input logic [2:0] a);
    q = a;
  endfunction
  function automatic logic [2:0] h(input logic [2:0] a);
    return a;
  endfunction
  if (1) begin : gb
  initial begin
    logic [2:0] e;
    r = 3'b0;
    begin
      e[0] = d[1];
      case (d[2:0]) e: r = 3'b1; default: r = 3'b0; endcase
    end
  end
  end
  assign o = r;
endmodule
