#include "modelkabwrapper.h"

ModelKabWrapper::ModelKabWrapper(QObject *parent) : QObject(parent)
{

}
void ModelKabWrapper::set(const TModelKab& m) {
    m_ = m;
    emit modelKabChanged();
}
QVariant ModelKabWrapper::getModelKab() const {
    QVariantMap ctrls1;
    ctrls1.insert("tbl_illumination_ki" , QVariant(m_.CTRLS1.tbl_illumination_ki));
    ctrls1.insert("btn_lamptest" , QVariant(m_.CTRLS1.btn_lamptest));
    ctrls1.insert("tbl_night" , QVariant(m_.CTRLS1.tbl_night));
    ctrls1.insert("rst_dinstr_bright" , QVariant(m_.CTRLS1.rst_dinstr_bright));
    ctrls1.insert("rst_instrplac" , QVariant(m_.CTRLS1.rst_instrplac));
    ctrls1.insert("rst_light_lft_side" , QVariant(m_.CTRLS1.rst_light_lft_side));
    ctrls1.insert("rst_floodlight" , QVariant(m_.CTRLS1.rst_floodlight));
    QVariantMap ctrls2;
    QVariantMap model;
    model.insert("CTRLS1" , ctrls1);
    model.insert("CTRLS2", ctrls2);



    return model;
}
