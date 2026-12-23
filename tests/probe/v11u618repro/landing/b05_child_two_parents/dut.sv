module child #(parameter logic [3:0] p = 10/0) (output real o);
  assign o = p;
endmodule
module mid(output real o); child u(.o(o)); endmodule
module top(output real o, output real o2);
  mid a(.o(o));
  mid b(.o(o2));
endmodule
