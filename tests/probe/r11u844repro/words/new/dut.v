module m_net(output o);
  wire new;
  assign new = 1'b1;
  assign o = new;
endmodule
module m_var(output reg o);
  reg new;
  initial begin
    new = 1'b0;
    o = new;
  end
endmodule
module m_port(input new, output o);
  assign o = new;
endmodule
module m_param(output [3:0] o);
  parameter new = 4'd3;
  assign o = new;
endmodule
module sub(output o);
  assign o = 1'b1;
endmodule
module m_inst(output o);
  sub new(.o(o));
endmodule
module new(output o);
  assign o = 1'b1;
endmodule
module m_module(output o);
  new u(.o(o));
endmodule
module m_func(output o);
  function new;
    input a;
    new = a;
  endfunction
  assign o = new(1'b1);
endmodule
module m_task(output reg o);
  task new;
    output x;
    x = 1'b1;
  endtask
  initial new(o);
endmodule
module m_genvar(output [1:0] o);
  genvar new;
  generate
    for (new = 0; new < 2; new = new + 1) begin : g
      assign o[new] = 1'b1;
    end
  endgenerate
endmodule
module m_label(output reg o);
  initial begin : new
    o = 1'b1;
  end
endmodule
