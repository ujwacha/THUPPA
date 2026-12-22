/**<!--
* Copyright (C) 2024 - 2026 Advanced Micro Devices, Inc.
* Auto-generated graph class
* -->*/

#ifndef __GENERATED_GRAPH_CLASS_H__
#define __GENERATED_GRAPH_CLASS_H__

#include "aeg_baremetal_api.h"
#if defined(__AIESIM__) || defined(__ADF_FRONTEND__)
#include "aeg_baremetal_graph_sim_base.h"
#endif
#ifndef AbrGraph
#define AbrGraph BaremetalGraph
#endif

class GmioApiImpl;
class ExternalBufferApiImpl;
class RtpApiImpl;
class SharedBufferApiImpl;

namespace aeg {
struct mygraph {};
}

template<typename GraphTag>
struct AEGGraph;

class aeg_mygraph : public AbrGraph {
public:
    aeg::detail::OutputPLIO tempout0;
    aeg::detail::InputPLIO tempin0;
    aeg::detail::OutputPLIO tempout1;
    aeg::detail::InputPLIO tempin1;
    aeg::detail::OutputPLIO tempout2;
    aeg::detail::InputPLIO tempin2;
    aeg_mygraph(const std::string& graphName = "mygraph") 
        : AbrGraph(graphName),
          tempout0("mygraph.tempout0",
            this->getGraphImpl()
            ),
          tempin0("mygraph.tempin0",
            this->getGraphImpl()
            ),
          tempout1("mygraph.tempout1",
            this->getGraphImpl()
            ),
          tempin1("mygraph.tempin1",
            this->getGraphImpl()
            ),
          tempout2("mygraph.tempout2",
            this->getGraphImpl()
            ),
          tempin2("mygraph.tempin2",
            this->getGraphImpl()
            ) {}
};

template<>
struct AEGGraph<aeg::mygraph> : aeg_mygraph {
    using aeg_mygraph::aeg_mygraph;
};


#endif // __GENERATED_GRAPH_CLASS_H__
