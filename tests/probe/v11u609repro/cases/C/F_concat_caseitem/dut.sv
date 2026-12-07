module dut(input logic [7:0] d, output logic [2:0] o);
  logic [2:0] q;
  logic [7:0] mem [0:7];
  task automatic g(input logic [2:0] a);
    q = a;
  endtask
  function automatic logic [2:0] h(input logic [2:0] a);
    return a;
  endfunction
  function automatic void vf(input logic [2:0] a);
    q = a;
  endfunction
  function automatic logic [2:0] f(input logic [7:0] v);
    logic [2:0] e;
    logic [2:0] r;
    r = 3'b0;
    begin
      e[0] = v[1];
      case (v[3:0]) {e, 1'b0}: r = 3'b1; default: r = 3'b0; endcase
    end
    return r;
  endfunction
  assign o = f(d);
endmodule
