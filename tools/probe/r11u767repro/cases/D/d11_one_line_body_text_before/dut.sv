`define uvm_file `__FILE__
`define uvm_line `__LINE__
`define J(q) jn(q)
`define W1(ID, MSG) ro.warn(ID, MSG, 0, "", 0, "", 1)
`define uvm_report_begin(SEVERITY, ID, VERBOSITY, RO=uvm_get_report_object()) \
   begin \
     r _local_report_object_;\
     _local_report_object_ = RO.get() ; \
     if ((_local_report_object_.lvl(SEVERITY, ID) >= VERBOSITY) && \
         (_local_report_object_.act(SEVERITY, ID) != 0)) begin

`define uvm_report_end \
     end \
   end

`define uvm_warning_context(ID, MSG, RO) \
  `uvm_report_begin(1, ID, 0, RO) \
   _local_report_object_.warn(ID, MSG, 0, `uvm_file, `uvm_line, "", 1); \
  `uvm_report_end

package p;
  function string jn(string q[$]); return ""; endfunction
  class r;
    function r get(); return this; endfunction
    function int lvl(int s, string id); return 0; endfunction
    function int act(int s, string id); return 0; endfunction
    function void warn(string id, string m, int v, string f, int l, string x, bit b); endfunction
  endclass
  class c;
    static function void check(r ro);
      string q[$];
      if (q.size() > 1) begin
        q.push_back("x"); `W1("M",
        `J(q)
        );
        q.push_back("y");
      end
    endfunction
    static function string dump();
      string m[$];
      int t;
      foreach (m[i]) begin
        m.push_back("a");
      end
      return "";
    endfunction
  endclass
endpackage
module top;
endmodule
