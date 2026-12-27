module m_net(output o);
  wire sample;
  assign sample = 1'b1;
  assign o = sample;
endmodule
module m_var(output reg o);
  reg sample;
  initial begin
    sample = 1'b0;
    o = sample;
  end
endmodule
module m_port(input sample, output o);
  assign o = sample;
endmodule
module m_param(output [3:0] o);
  parameter sample = 4'd3;
  assign o = sample;
endmodule
module sub(output o);
  assign o = 1'b1;
endmodule
module m_inst(output o);
  sub sample(.o(o));
endmodule
module sample(output o);
  assign o = 1'b1;
endmodule
module m_module(output o);
  sample u(.o(o));
endmodule
module m_func(output o);
  function sample;
    input a;
    sample = a;
  endfunction
  assign o = sample(1'b1);
endmodule
module m_task(output reg o);
  task sample;
    output x;
    x = 1'b1;
  endtask
  initial sample(o);
endmodule
module m_genvar(output [1:0] o);
  genvar sample;
  generate
    for (sample = 0; sample < 2; sample = sample + 1) begin : g
      assign o[sample] = 1'b1;
    end
  endgenerate
endmodule
module m_label(output reg o);
  initial begin : sample
    o = 1'b1;
  end
endmodule
