package io.flutter.plugins.androidalarmmanager

import java.io.Serializable

class AlarmEntity(val id: Int, val sortOrder: Int, val title: String, val soundType: String) : Serializable {

    override fun toString(): String {
        return "AlarmEntity(id=$id, sortOrder=$sortOrder, title='$title', soundFileUri='$soundType')"
    }
}